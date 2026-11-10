.class public Lcom/hozonauto/widget/utils/RadiusUtil;
.super Ljava/lang/Object;
.source "RadiusUtil.java"


# direct methods
.method public static setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "drawable",
            "topLeftRadius",
            "topRightRadius",
            "bottomLeftRadius",
            "bottomRightRadius"
        }
    .end annotation

    const/16 v0, 0x8

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v2, 0x1

    aput p1, v0, v2

    const/4 p1, 0x2

    aput p2, v0, p1

    const/4 p1, 0x3

    aput p2, v0, p1

    const/4 p1, 0x4

    aput p4, v0, p1

    const/4 p1, 0x5

    aput p4, v0, p1

    const/4 p1, 0x6

    aput p3, v0, p1

    const/4 p1, 0x7

    aput p3, v0, p1

    .line 49
    instance-of p1, p0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz p1, :cond_36

    .line 50
    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    .line 51
    invoke-virtual {p0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result p1

    :goto_26
    if-ge v1, p1, :cond_5c

    .line 53
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p2, :cond_33

    .line 55
    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 58
    :cond_36
    instance-of p1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_40

    .line 59
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 60
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_5c

    .line 61
    :cond_40
    instance-of p1, p0, Landroid/graphics/drawable/StateListDrawable;

    if-eqz p1, :cond_5c

    .line 62
    check-cast p0, Landroid/graphics/drawable/StateListDrawable;

    .line 63
    :goto_46
    invoke-virtual {p0}, Landroid/graphics/drawable/StateListDrawable;->getStateCount()I

    move-result p1

    if-ge v1, p1, :cond_5c

    .line 64
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/StateListDrawable;->getStateDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 65
    instance-of p2, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p2, :cond_59

    .line 66
    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    .line 67
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    :cond_59
    add-int/lit8 v1, v1, 0x1

    goto :goto_46

    :cond_5c
    :goto_5c
    return-void
.end method
