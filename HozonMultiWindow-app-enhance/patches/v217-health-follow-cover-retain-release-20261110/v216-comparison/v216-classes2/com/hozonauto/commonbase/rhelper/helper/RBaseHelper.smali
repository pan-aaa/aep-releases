.class public Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
.super Ljava/lang/Object;
.source "RBaseHelper.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/view/View;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Object;",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;"
    }
.end annotation


# instance fields
.field protected BG_TYPE_COLOR:I

.field protected BG_TYPE_IMG:I

.field private mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

.field private mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

.field private mBackgroundColorChecked:I

.field private mBackgroundColorCheckedArray:[I

.field private mBackgroundColorId:I

.field private mBackgroundColorNormal:I

.field private mBackgroundColorNormalArray:[I

.field private mBackgroundColorPressed:I

.field private mBackgroundColorPressedArray:[I

.field private mBackgroundColorSelected:I

.field private mBackgroundColorSelectedArray:[I

.field private mBackgroundColorUnable:I

.field private mBackgroundColorUnableArray:[I

.field private mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

.field private mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

.field private mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

.field private mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

.field private mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

.field private mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

.field private mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

.field private mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

.field private mBorderColorChecked:I

.field private mBorderColorNormal:I

.field private mBorderColorPressed:I

.field private mBorderColorSelected:I

.field private mBorderColorUnable:I

.field private mBorderDashGap:F

.field private mBorderDashWidth:F

.field private mBorderRadii:[F

.field private mBorderWidthChecked:I

.field private mBorderWidthNormal:I

.field private mBorderWidthPressed:I

.field private mBorderWidthSelected:I

.field private mBorderWidthUnable:I

.field protected mClipHelper:Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

.field private mClipLayout:Z

.field protected mContext:Landroid/content/Context;

.field private mCornerRadius:F

.field private mCornerRadiusBottomLeft:F

.field private mCornerRadiusBottomRight:F

.field private mCornerRadiusTopLeft:F

.field private mCornerRadiusTopRight:F

.field private mGradientCenterX:F

.field private mGradientCenterY:F

.field private mGradientRadius:F

.field private mGradientType:I

.field private mHasCheckedBgBmp:Z

.field private mHasCheckedBgColor:Z

.field private mHasCheckedBorderColor:Z

.field private mHasCheckedBorderWidth:Z

.field private mHasPressedBgBmp:Z

.field private mHasPressedBgColor:Z

.field private mHasPressedBorderColor:Z

.field private mHasPressedBorderWidth:Z

.field private mHasSelectedBgBmp:Z

.field private mHasSelectedBgColor:Z

.field private mHasSelectedBorderColor:Z

.field private mHasSelectedBorderWidth:Z

.field private mHasUnableBgBmp:Z

.field private mHasUnableBgColor:Z

.field private mHasUnableBorderColor:Z

.field private mHasUnableBorderWidth:Z

.field private mIsEnabled:Z

.field private mRippleColor:I

.field private mStateBackground:Landroid/graphics/drawable/StateListDrawable;

.field private mUseRipple:Z

.field protected mView:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mViewBackground:Landroid/graphics/drawable/Drawable;

.field private states:[[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/util/AttributeSet;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;",
            "Landroid/util/AttributeSet;",
            ")V"
        }
    .end annotation

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_COLOR:I

    const/4 v1, 0x3

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_IMG:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 49
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    .line 50
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    const/4 v1, -0x1

    .line 51
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    .line 52
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    .line 53
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    .line 54
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    .line 55
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    const/4 v1, 0x0

    .line 58
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    .line 59
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    .line 60
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    .line 61
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    .line 62
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    .line 65
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorId:I

    .line 66
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    .line 67
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    .line 68
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    .line 69
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    .line 70
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    .line 89
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    .line 94
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mIsEnabled:Z

    const/4 v0, 0x6

    new-array v0, v0, [[I

    .line 103
    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/16 v0, 0x8

    new-array v0, v0, [F

    .line 105
    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    .line 116
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgColor:Z

    .line 117
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgBmp:Z

    .line 118
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgColor:Z

    .line 119
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgBmp:Z

    .line 120
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgColor:Z

    .line 121
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgColor:Z

    .line 122
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgBmp:Z

    .line 123
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgBmp:Z

    .line 124
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderColor:Z

    .line 125
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderColor:Z

    .line 126
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderColor:Z

    .line 127
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderColor:Z

    .line 128
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderWidth:Z

    .line 129
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderWidth:Z

    .line 130
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderWidth:Z

    .line 131
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderWidth:Z

    .line 137
    new-instance v0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipHelper:Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

    .line 139
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipLayout:Z

    .line 142
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    .line 143
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mContext:Landroid/content/Context;

    .line 144
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    .line 146
    invoke-direct {p0, p1, p3}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->initAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 148
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->addOnGlobalLayoutListener()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)[F
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    return-object p0
.end method

.method private addOnGlobalLayoutListener()V
    .registers 3

    .line 553
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    .line 554
    :cond_5
    new-instance v1, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$1;-><init>(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method private getBackgroundDrawable(ZI)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 503
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    return-object p1
.end method

.method private getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;
    .registers 9
    .param p2    # I
        .annotation build Landroidx/annotation/StyleableRes;
        .end annotation
    .end param

    .line 583
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_COLOR:I

    const/4 v1, 0x0

    .line 589
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    .line 591
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 592
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_COLOR:I

    :goto_10
    move-object p2, v3

    goto :goto_46

    .line 594
    :cond_12
    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "color"

    .line 595
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b

    .line 596
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 597
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_COLOR:I

    goto :goto_10

    :cond_2b
    const-string v5, "mipmap"

    .line 598
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3e

    const-string v5, "drawable"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    goto :goto_3e

    :cond_3c
    move p1, v1

    goto :goto_10

    .line 599
    :cond_3e
    :goto_3e
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->BG_TYPE_IMG:I

    .line 600
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    move-object p2, p1

    move p1, v1

    :goto_46
    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    .line 603
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    const/4 v0, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    const/4 p1, 0x2

    aput-object v3, v4, p1

    const/4 p1, 0x3

    aput-object p2, v4, p1

    const/4 p1, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, p1

    return-object v4
.end method

.method private hasCusBg()Z
    .registers 6

    .line 489
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_18

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    if-nez v0, :cond_18

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    if-nez v0, :cond_18

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    if-nez v0, :cond_18

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    if-nez v0, :cond_18

    move v0, v1

    goto :goto_19

    :cond_18
    move v0, v2

    .line 490
    :goto_19
    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    if-nez v3, :cond_2f

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnableArray:[I

    if-nez v3, :cond_2f

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressedArray:[I

    if-nez v3, :cond_2f

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorCheckedArray:[I

    if-nez v3, :cond_2f

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelectedArray:[I

    if-nez v3, :cond_2f

    move v3, v1

    goto :goto_30

    :cond_2f
    move v3, v2

    .line 491
    :goto_30
    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    if-nez v4, :cond_46

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v4, :cond_46

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

    if-nez v4, :cond_46

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v4, :cond_46

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v4, :cond_46

    move v4, v1

    goto :goto_47

    :cond_46
    move v4, v2

    :goto_47
    if-eqz v0, :cond_4f

    if-eqz v3, :cond_4f

    if-nez v4, :cond_4e

    goto :goto_4f

    :cond_4e
    move v1, v2

    :cond_4f
    :goto_4f
    return v1
.end method

.method private initAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 9

    .line 158
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/commonbase/R$styleable;->RBaseView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 160
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_corner_radius:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadius:F

    .line 161
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_corner_radius_top_left:I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopLeft:F

    .line 162
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_corner_radius_top_right:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopRight:F

    .line 163
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_corner_radius_bottom_left:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomLeft:F

    .line 164
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_corner_radius_bottom_right:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomRight:F

    .line 166
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_dash_width:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    .line 167
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_dash_gap:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    .line 168
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_width_normal:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    .line 169
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_width_pressed:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    .line 170
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_width_unable:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    .line 171
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_width_checked:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    .line 172
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_width_selected:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    .line 173
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_color_normal:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    .line 174
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_color_pressed:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    .line 175
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_color_unable:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    .line 176
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_color_checked:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    .line 177
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_border_color_selected:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    .line 180
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_background_normal:I

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;

    move-result-object p2

    const/4 v2, 0x4

    .line 181
    aget-object v2, p2, v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorId:I

    const/4 v2, 0x1

    .line 182
    aget-object v3, p2, v2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    const/4 v3, 0x2

    .line 183
    aget-object v4, p2, v3

    check-cast v4, [I

    iput-object v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    const/4 v4, 0x3

    .line 184
    aget-object p2, p2, v4

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    .line 186
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_background_pressed:I

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;

    move-result-object p2

    .line 187
    aget-object v5, p2, v2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    .line 188
    aget-object v5, p2, v3

    check-cast v5, [I

    iput-object v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressedArray:[I

    .line 189
    aget-object p2, p2, v4

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    .line 191
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_background_unable:I

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;

    move-result-object p2

    .line 192
    aget-object v5, p2, v2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    .line 193
    aget-object v5, p2, v3

    check-cast v5, [I

    iput-object v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnableArray:[I

    .line 194
    aget-object p2, p2, v4

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

    .line 196
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_background_checked:I

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;

    move-result-object p2

    .line 197
    aget-object v5, p2, v2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    .line 198
    aget-object v5, p2, v3

    check-cast v5, [I

    iput-object v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorCheckedArray:[I

    .line 199
    aget-object p2, p2, v4

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

    .line 201
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_background_selected:I

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundInfo(Landroid/content/res/TypedArray;I)[Ljava/lang/Object;

    move-result-object p2

    .line 202
    aget-object v5, p2, v2

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    .line 203
    aget-object v3, p2, v3

    check-cast v3, [I

    iput-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelectedArray:[I

    .line 204
    aget-object p2, p2, v4

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

    .line 206
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_gradient_type:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    .line 207
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_gradient_radius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    .line 208
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_gradient_centerX:I

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    .line 209
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_gradient_centerY:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    .line 211
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_enabled:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mIsEnabled:Z

    .line 213
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_ripple:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mUseRipple:Z

    .line 214
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_ripple_color:I

    const/high16 v0, -0x10000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mRippleColor:I

    .line 216
    sget p2, Lcom/hozonauto/commonbase/R$styleable;->RBaseView_clip_layout:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipLayout:Z

    .line 218
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 221
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setup()V

    return-void
.end method

.method private initClip()V
    .registers 5

    .line 611
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipHelper:Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipLayout:Z

    new-instance v3, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$2;

    invoke-direct {v3, p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper$2;-><init>(Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->initClip(Landroid/view/View;ZLcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;)V

    return-void
.end method

.method private setBackgroundState()V
    .registers 7

    .line 454
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->hasCusBg()Z

    move-result v0

    .line 457
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v1, v1, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    const/4 v5, -0x1

    if-ne v1, v5, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    if-ne v1, v5, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    if-ne v1, v5, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    if-ne v1, v5, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    if-ne v1, v5, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    if-nez v1, :cond_40

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    if-eqz v1, :cond_3e

    goto :goto_40

    :cond_3e
    move v1, v4

    goto :goto_41

    :cond_40
    :goto_40
    move v1, v3

    .line 464
    :goto_41
    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadius:F

    cmpl-float v2, v5, v2

    if-nez v2, :cond_63

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopLeft:F

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-nez v2, :cond_63

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopRight:F

    cmpl-float v2, v2, v5

    if-nez v2, :cond_63

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomLeft:F

    cmpl-float v2, v2, v5

    if-nez v2, :cond_63

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomRight:F

    cmpl-float v2, v2, v5

    if-eqz v2, :cond_61

    goto :goto_63

    :cond_61
    move v2, v4

    goto :goto_64

    :cond_63
    :goto_63
    move v2, v3

    :goto_64
    if-nez v0, :cond_6c

    if-nez v2, :cond_6c

    if-eqz v1, :cond_6b

    goto :goto_6c

    :cond_6b
    move v3, v4

    :cond_6c
    :goto_6c
    if-nez v3, :cond_79

    .line 475
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->useRipple()Z

    move-result v0

    if-nez v0, :cond_79

    .line 476
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mViewBackground:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_81

    .line 479
    :cond_79
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mRippleColor:I

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->getBackgroundDrawable(ZI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    .line 485
    :goto_81
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setBorder()V
    .registers 6

    .line 512
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 513
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 514
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 515
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 516
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderDashGap:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    return-void
.end method

.method private setGradient()V
    .registers 4

    .line 377
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 378
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 379
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 380
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 381
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 382
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 383
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 384
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 385
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 386
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 387
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 388
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    .line 389
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientType:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 390
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientRadius:F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 391
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterX:F

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mGradientCenterY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientCenter(FF)V

    return-void
.end method

.method private setRadius()V
    .registers 11

    .line 523
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ltz v1, :cond_22

    .line 524
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    aput v0, v1, v9

    .line 525
    aput v0, v1, v8

    .line 526
    aput v0, v1, v7

    .line 527
    aput v0, v1, v6

    .line 528
    aput v0, v1, v5

    .line 529
    aput v0, v1, v4

    .line 530
    aput v0, v1, v3

    .line 531
    aput v0, v1, v2

    goto :goto_3c

    .line 533
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopLeft:F

    aput v1, v0, v9

    .line 534
    aput v1, v0, v8

    .line 535
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusTopRight:F

    aput v1, v0, v7

    .line 536
    aput v1, v0, v6

    .line 537
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomRight:F

    aput v1, v0, v5

    .line 538
    aput v1, v0, v4

    .line 539
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mCornerRadiusBottomLeft:F

    aput v1, v0, v3

    .line 540
    aput v1, v0, v2

    .line 542
    :goto_3c
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 543
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 544
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 545
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 546
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderRadii:[F

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-void
.end method

.method private setStateListDrawable()V
    .registers 4

    .line 439
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    .line 441
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_12

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    :cond_12
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 442
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x1

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_22

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    :cond_22
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 443
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x2

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_32

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    :cond_32
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 444
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x3

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_42

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    :cond_42
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 445
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x4

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_52

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    :cond_52
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 446
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v2, 0x5

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_62

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    :cond_62
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setup()V
    .registers 7

    .line 235
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 236
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    iget-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mIsEnabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 238
    :cond_f
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    .line 239
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    .line 240
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    .line 241
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    .line 242
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    .line 243
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mViewBackground:Landroid/graphics/drawable/Drawable;

    .line 244
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mStateBackground:Landroid/graphics/drawable/StateListDrawable;

    .line 246
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->states:[[I

    const/4 v1, 0x1

    new-array v2, v1, [I

    const v3, -0x101009e

    const/4 v4, 0x0

    aput v3, v2, v4

    aput-object v2, v0, v4

    new-array v2, v1, [I

    const v3, 0x101009c

    aput v3, v2, v4

    .line 247
    aput-object v2, v0, v1

    const/4 v2, 0x2

    new-array v3, v1, [I

    const v5, 0x10100a7

    aput v5, v3, v4

    .line 248
    aput-object v3, v0, v2

    const/4 v2, 0x3

    new-array v3, v1, [I

    const v5, 0x10100a0

    aput v5, v3, v4

    .line 249
    aput-object v3, v0, v2

    const/4 v2, 0x4

    new-array v3, v1, [I

    const v5, 0x10100a1

    aput v5, v3, v4

    .line 250
    aput-object v3, v0, v2

    const/4 v2, 0x5

    new-array v3, v1, [I

    const v5, 0x101009e

    aput v5, v3, v4

    .line 251
    aput-object v3, v0, v2

    .line 254
    invoke-direct {p0, v1}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setupDefaultValue(Z)V

    .line 257
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setGradient()V

    .line 260
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setStateListDrawable()V

    .line 263
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setBorder()V

    .line 266
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setRadius()V

    .line 269
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setBackgroundState()V

    return-void
.end method

.method private setupDefaultValue(Z)V
    .registers 5

    if-eqz p1, :cond_a7

    .line 286
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressedArray:[I

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    move p1, v0

    goto :goto_10

    :cond_f
    :goto_f
    move p1, v1

    :goto_10
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgColor:Z

    .line 287
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    if-nez p1, :cond_1d

    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnableArray:[I

    if-eqz p1, :cond_1b

    goto :goto_1d

    :cond_1b
    move p1, v0

    goto :goto_1e

    :cond_1d
    :goto_1d
    move p1, v1

    :goto_1e
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgColor:Z

    .line 288
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    if-nez p1, :cond_2b

    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorCheckedArray:[I

    if-eqz p1, :cond_29

    goto :goto_2b

    :cond_29
    move p1, v0

    goto :goto_2c

    :cond_2b
    :goto_2b
    move p1, v1

    :goto_2c
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgColor:Z

    .line 289
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    if-nez p1, :cond_39

    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelectedArray:[I

    if-eqz p1, :cond_37

    goto :goto_39

    :cond_37
    move p1, v0

    goto :goto_3a

    :cond_39
    :goto_39
    move p1, v1

    :goto_3a
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgColor:Z

    .line 290
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_42

    move p1, v1

    goto :goto_43

    :cond_42
    move p1, v0

    :goto_43
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgBmp:Z

    .line 291
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_4b

    move p1, v1

    goto :goto_4c

    :cond_4b
    move p1, v0

    :goto_4c
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgBmp:Z

    .line 292
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_54

    move p1, v1

    goto :goto_55

    :cond_54
    move p1, v0

    :goto_55
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgBmp:Z

    .line 293
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_5d

    move p1, v1

    goto :goto_5e

    :cond_5d
    move p1, v0

    :goto_5e
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgBmp:Z

    .line 294
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    if-eqz p1, :cond_66

    move p1, v1

    goto :goto_67

    :cond_66
    move p1, v0

    :goto_67
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderColor:Z

    .line 295
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    if-eqz p1, :cond_6f

    move p1, v1

    goto :goto_70

    :cond_6f
    move p1, v0

    :goto_70
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderColor:Z

    .line 296
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    if-eqz p1, :cond_78

    move p1, v1

    goto :goto_79

    :cond_78
    move p1, v0

    :goto_79
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderColor:Z

    .line 297
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    if-eqz p1, :cond_81

    move p1, v1

    goto :goto_82

    :cond_81
    move p1, v0

    :goto_82
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderColor:Z

    .line 298
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    const/4 v2, -0x1

    if-eq p1, v2, :cond_8b

    move p1, v1

    goto :goto_8c

    :cond_8b
    move p1, v0

    :goto_8c
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderWidth:Z

    .line 299
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    if-eq p1, v2, :cond_94

    move p1, v1

    goto :goto_95

    :cond_94
    move p1, v0

    :goto_95
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderWidth:Z

    .line 300
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    if-eq p1, v2, :cond_9d

    move p1, v1

    goto :goto_9e

    :cond_9d
    move p1, v0

    :goto_9e
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderWidth:Z

    .line 301
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    if-eq p1, v2, :cond_a5

    move v0, v1

    :cond_a5
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderWidth:Z

    .line 305
    :cond_a7
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgColor:Z

    if-nez p1, :cond_b3

    .line 306
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    .line 307
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressedArray:[I

    .line 309
    :cond_b3
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBgBmp:Z

    if-nez p1, :cond_bb

    .line 310
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressedBmp:Landroid/graphics/drawable/Drawable;

    .line 312
    :cond_bb
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgColor:Z

    if-nez p1, :cond_c7

    .line 313
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    .line 314
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnableArray:[I

    .line 316
    :cond_c7
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBgBmp:Z

    if-nez p1, :cond_cf

    .line 317
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnableBmp:Landroid/graphics/drawable/Drawable;

    .line 319
    :cond_cf
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgColor:Z

    if-nez p1, :cond_db

    .line 320
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    .line 321
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorCheckedArray:[I

    .line 323
    :cond_db
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgColor:Z

    if-nez p1, :cond_e7

    .line 324
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    .line 325
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelectedArray:[I

    .line 327
    :cond_e7
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBgBmp:Z

    if-nez p1, :cond_ef

    .line 328
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundCheckedBmp:Landroid/graphics/drawable/Drawable;

    .line 330
    :cond_ef
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBgBmp:Z

    if-nez p1, :cond_f7

    .line 331
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelectedBmp:Landroid/graphics/drawable/Drawable;

    .line 335
    :cond_f7
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormal:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 336
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundPressed:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorPressed:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 337
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundUnable:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorUnable:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 338
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundChecked:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorChecked:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 339
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundSelected:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorSelected:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 342
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderWidth:Z

    if-nez p1, :cond_122

    .line 343
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthPressed:I

    .line 345
    :cond_122
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderWidth:Z

    if-nez p1, :cond_12a

    .line 346
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthUnable:I

    .line 348
    :cond_12a
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderWidth:Z

    if-nez p1, :cond_132

    .line 349
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthChecked:I

    .line 351
    :cond_132
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderWidth:Z

    if-nez p1, :cond_13a

    .line 352
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderWidthSelected:I

    .line 354
    :cond_13a
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasPressedBorderColor:Z

    if-nez p1, :cond_142

    .line 355
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorPressed:I

    .line 357
    :cond_142
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasUnableBorderColor:Z

    if-nez p1, :cond_14a

    .line 358
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorUnable:I

    .line 360
    :cond_14a
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasCheckedBorderColor:Z

    if-nez p1, :cond_152

    .line 361
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorChecked:I

    .line 363
    :cond_152
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mHasSelectedBorderColor:Z

    if-nez p1, :cond_15a

    .line 364
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBorderColorSelected:I

    :cond_15a
    return-void
.end method

.method private updateBackgroundValue()V
    .registers 2

    const/4 v0, 0x0

    .line 411
    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setupDefaultValue(Z)V

    .line 412
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setStateListDrawable()V

    .line 413
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setBackgroundState()V

    return-void
.end method


# virtual methods
.method public applySkin()V
    .registers 3

    .line 642
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorId:I

    if-eqz v0, :cond_d

    .line 643
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->setBackgroundColorNormal(I)Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    :cond_d
    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 623
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipHelper:Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onGlobalLayout()V
    .registers 2

    .line 634
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 635
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 638
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->initClip()V

    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 12

    .line 628
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mClipHelper:Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->onLayout(ZIIII)V

    return-void
.end method

.method public setBackgroundColorNormal(I)Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/ColorInt;
        .end annotation
    .end param

    .line 396
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormal:I

    const/4 p1, 0x0

    .line 397
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundColorNormalArray:[I

    .line 398
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mBackgroundNormalBmp:Landroid/graphics/drawable/Drawable;

    .line 399
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->updateBackgroundValue()V

    return-object p0
.end method

.method public useRipple()Z
    .registers 2

    .line 507
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mUseRipple:Z

    return v0
.end method
