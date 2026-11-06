.class public Lcom/hozon/view/interpolator/EaseInOut2Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseInOut2Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const v0, 0x3f0a3d71    # 0.54f

    const/4 v1, 0x0

    const v2, 0x3f028f5c    # 0.51f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
