.class public Lcom/hozonauto/commonbase/widget/SkinCompatGlideImageView;
.super Lcom/hozonauto/commonbase/rhelper/RImageView;
.source "SkinCompatGlideImageView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/rhelper/RImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/RImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 24
    invoke-super {p0, p1}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setImageResource(I)V
    .registers 2

    .line 30
    invoke-super {p0, p1}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setImageResource(I)V

    return-void
.end method
