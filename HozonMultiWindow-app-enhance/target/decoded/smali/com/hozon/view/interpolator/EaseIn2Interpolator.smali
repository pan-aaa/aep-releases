.class public Lcom/hozon/view/interpolator/EaseIn2Interpolator;
.super Landroid/view/animation/PathInterpolator;
.source "EaseIn2Interpolator.java"


# direct methods
.method public constructor <init>()V
    .locals 4

    const v0, 0x3f0a3d71    # 0.54f

    const/4 v1, 0x0

    const/high16 v2, 0x3f400000    # 0.75f

    const v3, 0x3f0f5c29    # 0.56f

    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-void
.end method
