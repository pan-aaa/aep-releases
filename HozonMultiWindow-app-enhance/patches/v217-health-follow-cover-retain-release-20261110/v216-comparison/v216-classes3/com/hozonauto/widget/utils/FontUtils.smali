.class public Lcom/hozonauto/widget/utils/FontUtils;
.super Ljava/lang/Object;
.source "FontUtils.java"


# direct methods
.method public static varargs setTextSizeByFontScale(I[Landroid/widget/TextView;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resId",
            "textViews"
        }
    .end annotation

    if-eqz p1, :cond_1d

    .line 72
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_1d

    aget-object v3, p1, v2

    if-eqz v3, :cond_1a

    .line 74
    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_1d
    return-void
.end method
