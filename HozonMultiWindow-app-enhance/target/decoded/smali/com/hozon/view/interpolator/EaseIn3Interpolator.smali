.class public Lcom/hozon/view/interpolator/EaseIn3Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseIn3Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const/high16 v0, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ec28f5c    # 0.38f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
