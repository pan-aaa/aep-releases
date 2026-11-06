.class public Lcom/hozon/view/interpolator/EaseIn1Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseIn1Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3ec28f5c    # 0.38f

    .line 11
    invoke-direct {p0, v0, v0, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
